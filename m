From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-prompt: 1.7.0 -> 1.10.0
Date: Fri, 18 Jul 2025 03:54:51 +0000
Message-ID: <426226.c3086628297@nixpkgs.nixlore.dev>
In-Reply-To: <426226@nixpkgs.nixlore.dev>
References: <426226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426226#issuecomment-3086628297
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this hunk seems to help:
```
diff --git a/pkgs/development/python-modules/sphinx-version-warning/default.nix b/pkgs/development/python-modules/sphinx-version-warning/default.nix
index 22ccb2d67599..a92314d1f653 100644
--- a/pkgs/development/python-modules/sphinx-version-warning/default.nix
+++ b/pkgs/development/python-modules/sphinx-version-warning/default.nix
@@ -27,10 +27,14 @@ buildPythonPackage {
   outputs = [
     "out"
     "doc"
   ];

+  postPatch = ''
+    substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
+  '';
+
   src = fetchFromGitHub {
     owner = "humitos";
     repo = "sphinx-version-warning";
     rev = "a82156c2ea08e5feab406514d0ccd9d48a345f48";
     hash = "sha256-WnJYMk1gPLT0dBn7lmxVDNVkLYkDCgQOtM9fQ3kc6k0=";

```

Will try to make a proper PR on these weekends.
