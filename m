From: "Petingoso" <petingavasco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linx-server: unstable-2021-12-24 -> 2026-08-15
Date: Thu, 10 Sep 2026 09:22:53 +0000
Message-ID: <561861.patch.007caf4873f5@nixpkgs.nixlore.dev>
In-Reply-To: <561861@nixpkgs.nixlore.dev>
References: <561861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561861/commits/007caf4873f5529c148c585f1f8b1355e46d157d
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linx-server/package.nix | 79 +++++++++++++++++++------
 pkgs/by-name/li/linx-server/test.patch  | 74 -----------------------
 2 files changed, 61 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/li/linx-server/test.patch

diff --git a/pkgs/by-name/li/linx-server/package.nix b/pkgs/by-name/li/linx-server/package.nix
index e4fb7eedae43..b038896b11e5 100644
--- a/pkgs/by-name/li/linx-server/package.nix
+++ b/pkgs/by-name/li/linx-server/package.nix
@@ -1,34 +1,77 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  go-rice,
   lib,
+  stdenv,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  nodejs_24,
+  pnpm_11,
 }:
-
-buildGoModule {
-  pname = "linx-server";
-  version = "unstable-2021-12-24";
+let
+  pname = "linx-server-gabe565";
+  version = "2026-08-15";
 
   src = fetchFromGitHub {
-    owner = "zizzydizzymc";
+    owner = "gabe565";
     repo = "linx-server";
-    rev = "3f503442f10fca68a3212975b23cf74d92c9988c";
-    hash = "sha256-tTHw/rIb2Gs5i5vZKsSgbUePIY7Np6HofBXu4TTjKbw=";
+    rev = "34fb43876850cfae410f965901cefc6d992a7ac3";
+    hash = "sha256-I76yAhwaBY8w3aWpeW8HRcLz8zUNX0j7lt3cqG7Wkak=";
   };
+  frontend-assets = stdenv.mkDerivation {
+    pname = "${pname}-frontend";
+    inherit version src;
+
+    nativeBuildInputs = [
+      pnpmConfigHook
+      nodejs_24
+      pnpm_11
+    ];
+
+    sourceRoot = "${src.name}/assets/static";
 
-  # upstream tests are broken, see zizzydizzymc/linx-server#34
-  patches = [ ./test.patch ];
+    pnpmDeps = fetchPnpmDeps {
+      pname = "${pname}-pnpm-deps";
+      inherit version;
+      src = "${src}/assets/static";
+      hash = "sha256-ulBRt0BUKjy5uDtblUDDiyz705N94Vw19dOgWw7dROc=";
+      fetcherVersion = 4;
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r dist/. $out/
+    '';
+  };
+in
+buildGoModule {
+  inherit pname version src;
 
-  vendorHash = "sha256-/N3AXrPyENp3li4X86LNXsfBYbjJulk+0EAyogPNIpc=";
+  vendorHash = "sha256-DHVB2MO2oOgO3lhz+fbw/ksmq9ruhc6o8dboYxeGuIc=";
 
-  nativeBuildInputs = [ go-rice ];
+  preBuild = ''
+    rm -rf assets/static/dist
+    mkdir -p assets/static/dist
+    cp -r ${frontend-assets}/. assets/static/dist/
+  '';
 
-  preBuild = "rice embed-go";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
 
-  meta = {
-    description = "Self-hosted file/code/media sharing website";
-    homepage = "https://put.icu";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+  meta = with lib; {
+    description = "Self-hosted file/code/media sharing website (gabe565 fork)";
+    homepage = "https://github.com/gabe565/linx-server";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ petingoso ];
   };
 }
diff --git a/pkgs/by-name/li/linx-server/test.patch b/pkgs/by-name/li/linx-server/test.patch
deleted file mode 100644
index 7303aecaf8ef..000000000000
--- a/pkgs/by-name/li/linx-server/test.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-diff --git a/server_test.go b/server_test.go
-index fc225ce..2df3608 100644
---- a/server_test.go
-+++ b/server_test.go
-@@ -446,63 +446,6 @@ func TestPostJSONUpload(t *testing.T) {
- 	}
- }
- 
--func TestPostJSONUploadMaxExpiry(t *testing.T) {
--	mux := setup()
--	Config.maxExpiry = 300
--
--	// include 0 to test edge case
--	// https://github.com/andreimarcu/linx-server/issues/111
--	testExpiries := []string{"86400", "-150", "0"}
--	for _, expiry := range testExpiries {
--		w := httptest.NewRecorder()
--
--		filename := generateBarename() + ".txt"
--
--		var b bytes.Buffer
--		mw := multipart.NewWriter(&b)
--		fw, err := mw.CreateFormFile("file", filename)
--		if err != nil {
--			t.Fatal(err)
--		}
--
--		fw.Write([]byte("File content"))
--		mw.Close()
--
--		req, err := http.NewRequest("POST", "/upload/", &b)
--		req.Header.Set("Content-Type", mw.FormDataContentType())
--		req.Header.Set("Accept", "application/json")
--		req.Header.Set("Linx-Expiry", expiry)
--		if err != nil {
--			t.Fatal(err)
--		}
--
--		mux.ServeHTTP(w, req)
--
--		if w.Code != 200 {
--			t.Log(w.Body.String())
--			t.Fatalf("Status code is not 200, but %d", w.Code)
--		}
--
--		var myjson RespOkJSON
--		err = json.Unmarshal([]byte(w.Body.String()), &myjson)
--		if err != nil {
--			t.Fatal(err)
--		}
--
--		myExp, err := strconv.ParseInt(myjson.Expiry, 10, 64)
--		if err != nil {
--			t.Fatal(err)
--		}
--
--		expected := time.Now().Add(time.Duration(Config.maxExpiry) * time.Second).Unix()
--		if myExp != expected {
--			t.Fatalf("File expiry is not %d but %s", expected, myjson.Expiry)
--		}
--	}
--
--	Config.maxExpiry = 0
--}
--
- func TestPostExpiresJSONUpload(t *testing.T) {
- 	mux := setup()
- 	w := httptest.NewRecorder()
-@@ -1301,5 +1244,4 @@ func TestPutAndGetCLI(t *testing.T) {
- 	if !strings.HasPrefix(contentType, "text/plain") {
- 		t.Fatalf("Didn't receive file directly but %s", contentType)
- 	}
--
- }
