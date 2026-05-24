From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/85] ollama: remove interactive-launch-fix patch
Date: Sun, 24 May 2026 16:41:30 +0000
Message-ID: <523674.patch.c60d78627a8c@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/c60d78627a8c1bcb1e6330174750f80ee4019a0d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ol/ollama/interactive-launch-fix.patch    | 165 ------------------
 pkgs/by-name/ol/ollama/package.nix            |   1 -
 2 files changed, 166 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ollama/interactive-launch-fix.patch

diff --git a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch b/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
deleted file mode 100644
index b8d143daa2be..000000000000
--- a/pkgs/by-name/ol/ollama/interactive-launch-fix.patch
+++ /dev/null
@@ -1,165 +0,0 @@
---- a/cmd/launch/launch.go
-+++ b/cmd/launch/launch.go
-@@ -694,11 +694,19 @@
- 	models, needsConfigure := c.resolveEditorLaunchModels(ctx, saved, req)
- 
- 	if needsConfigure {
--		selected, err := c.selectMultiModelsForIntegration(ctx, runner, models)
--		if err != nil {
--			return err
-+		if c.policy.Confirm == LaunchConfirmAutoApprove && len(models) > 0 {
-+			// Non-interactive auto-approve with models already resolved:
-+			// skip the interactive picker and use the resolved models directly.
-+			if err := c.ensureModelsReady(ctx, models); err != nil {
-+				return err
-+			}
-+		} else {
-+			selected, err := c.selectMultiModelsForIntegration(ctx, runner, models)
-+			if err != nil {
-+				return err
-+			}
-+			models = selected
- 		}
--		models = selected
- 	} else if len(models) > 0 {
- 		if err := c.ensureModelsReady(ctx, models[:1]); err != nil {
- 			return err
-@@ -911,11 +919,19 @@
- 	}
- 
- 	if needsConfigure {
--		selected, err := c.selectSingleModelWithSelectorReady(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector, !skipReadiness)
--		if err != nil {
--			return "", false, err
-+		if c.policy.Confirm == LaunchConfirmAutoApprove && target != "" {
-+			// Non-interactive auto-approve with a model already specified:
-+			// skip the interactive picker and use the target directly.
-+			if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
-+				return "", false, err
-+			}
-+		} else {
-+			selected, err := c.selectSingleModelWithSelectorReady(ctx, fmt.Sprintf("Select model for %s:", runner), target, DefaultSingleSelector, !skipReadiness)
-+			if err != nil {
-+				return "", false, err
-+			}
-+			target = selected
- 		}
--		target = selected
- 	} else if !skipReadiness {
- 		if err := c.ensureModelsReady(ctx, []string{target}); err != nil {
- 			return "", false, err
---- a/cmd/launch/launch_test.go
-+++ b/cmd/launch/launch_test.go
-@@ -3004,6 +3004,112 @@
- 	}
- }
- 
-+func TestLaunchIntegration_EditorAutoApproveSkipsPickerWithModel(t *testing.T) {
-+	tmpDir := t.TempDir()
-+	setLaunchTestHome(t, tmpDir)
-+	withLauncherHooks(t)
-+	withInteractiveSession(t, false)
-+
-+	binDir := t.TempDir()
-+	writeFakeBinary(t, binDir, "droid")
-+	t.Setenv("PATH", binDir)
-+
-+	editor := &launcherEditorRunner{paths: []string{"/tmp/settings.json"}}
-+	withIntegrationOverride(t, "droid", editor)
-+
-+	DefaultMultiSelector = func(title string, items []ModelItem, preChecked []string) ([]string, error) {
-+		t.Fatal("multi selector should not be called in auto-approve mode with model override")
-+		return nil, nil
-+	}
-+
-+	DefaultConfirmPrompt = func(prompt string, options ConfirmOptions) (bool, error) {
-+		return true, nil
-+	}
-+
-+	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
-+		switch r.URL.Path {
-+		case "/api/tags":
-+			fmt.Fprint(w, `{"models":[{"name":"llama3.2"},{"name":"qwen3:8b"}]}`)
-+		case "/api/show":
-+			var req apiShowRequest
-+			_ = json.NewDecoder(r.Body).Decode(&req)
-+			fmt.Fprintf(w, `{"model":%q}`, req.Model)
-+		default:
-+			http.NotFound(w, r)
-+		}
-+	}))
-+	defer srv.Close()
-+	t.Setenv("OLLAMA_HOST", srv.URL)
-+
-+	policy := LaunchPolicy{
-+		Confirm:      LaunchConfirmAutoApprove,
-+		MissingModel: LaunchMissingModelAutoPull,
-+	}
-+	err := LaunchIntegration(context.Background(), IntegrationLaunchRequest{
-+		Name:           "droid",
-+		ModelOverride:  "llama3.2",
-+		ForceConfigure: true,
-+		Policy:         &policy,
-+	})
-+	if err != nil {
-+		t.Fatalf("LaunchIntegration returned error: %v", err)
-+	}
-+	if editor.ranModel != "llama3.2" {
-+		t.Fatalf("expected launch with model llama3.2, got %q", editor.ranModel)
-+	}
-+}
-+
-+func TestLaunchIntegration_SingleAutoApproveSkipsPickerWithModel(t *testing.T) {
-+	tmpDir := t.TempDir()
-+	setLaunchTestHome(t, tmpDir)
-+	withLauncherHooks(t)
-+	withInteractiveSession(t, false)
-+
-+	binDir := t.TempDir()
-+	writeFakeBinary(t, binDir, "claude")
-+	t.Setenv("PATH", binDir)
-+
-+	runner := &launcherSingleRunner{}
-+	withIntegrationOverride(t, "claude", runner)
-+
-+	DefaultSingleSelector = func(title string, items []ModelItem, current string) (string, error) {
-+		t.Fatal("single selector should not be called in auto-approve mode with model override")
-+		return "", nil
-+	}
-+
-+	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
-+		switch r.URL.Path {
-+		case "/api/tags":
-+			fmt.Fprint(w, `{"models":[{"name":"llama3.2"}]}`)
-+		case "/api/show":
-+			var req apiShowRequest
-+			_ = json.NewDecoder(r.Body).Decode(&req)
-+			fmt.Fprintf(w, `{"model":%q}`, req.Model)
-+		default:
-+			http.NotFound(w, r)
-+		}
-+	}))
-+	defer srv.Close()
-+	t.Setenv("OLLAMA_HOST", srv.URL)
-+
-+	policy := LaunchPolicy{
-+		Confirm:      LaunchConfirmAutoApprove,
-+		MissingModel: LaunchMissingModelAutoPull,
-+	}
-+	err := LaunchIntegration(context.Background(), IntegrationLaunchRequest{
-+		Name:           "claude",
-+		ModelOverride:  "llama3.2",
-+		ForceConfigure: true,
-+		Policy:         &policy,
-+	})
-+	if err != nil {
-+		t.Fatalf("LaunchIntegration returned error: %v", err)
-+	}
-+	if runner.ranModel != "llama3.2" {
-+		t.Fatalf("expected launch with model llama3.2, got %q", runner.ranModel)
-+	}
-+}
-+
- type apiShowRequest struct {
- 	Model string `json:"model"`
- }
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index b6397a3adea3..2b0abe7fd780 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -145,7 +145,6 @@ goBuild (finalAttrs: {
 
   patches = [
     ./ollama-no-openclaw-daemon.patch
-    ./interactive-launch-fix.patch
   ];
 
   src = fetchFromGitHub {
