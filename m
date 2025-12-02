From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleport: tsh hardcodes nix store path in kube config
Date: Tue, 02 Dec 2025 12:36:11 +0000
Message-ID: <465569.c3601818267@nixpkgs.nixlore.dev>
In-Reply-To: <465569@nixpkgs.nixlore.dev>
References: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569#issuecomment-3601818267
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patch it like this:

```
diff --git a/lib/autoupdate/agent/integrations.go b/lib/autoupdate/agent/integrations.go
index 8f24f59896..5bb424c34b 100644
--- a/lib/autoupdate/agent/integrations.go
+++ b/lib/autoupdate/agent/integrations.go
@@ -74,6 +74,9 @@ var ErrUnstableExecutable = errors.New("executable has unstable path")
 // since it started running. If a stable path cannot be found, an unstable path is returned with ErrUnstableExecutable.
 // The unstable path returned along with ErrUnstableExecutable will always be the result of os.Executable.
 func StableExecutable() (string, error) {
+	if override := os.Getenv("TELEPORT_STABLE_EXECUTABLE_OVERRIDE"); override != "" {
+		return override, nil
+	}
 	origPath, err := os.Executable()
 	if err != nil {
 		return origPath, trace.Wrap(err)
```

Then I wrap it:

```
wrapProgram $client/bin/tsh \
  --prefix PATH : "$client/bin" \
  --set-default TELEPORT_STABLE_EXECUTABLE_OVERRIDE tsh
```

Reading it from env might be overkill, but I wanted to be able to turn it off in case I had to.

Edit: Reading the code comment above, maybe we should actually wrap it in `ErrUnstableExecutable`.
