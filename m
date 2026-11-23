From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: don't override entire fixupPhase
Date: Mon, 23 Nov 2026 14:23:47 +0000
Message-ID: <591867.c7103934633@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867#issuecomment-7103934633
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and as counter intuitive as it seems, this is how you build only `bin/gh-stack`, because `main.go` lives there:
```diff
diff --git i/pkgs/by-name/gh/gh-stack/package.nix w/pkgs/by-name/gh/gh-stack/package.nix
index 7969097e4445..d71976e976a5 100644
--- i/pkgs/by-name/gh/gh-stack/package.nix
+++ w/pkgs/by-name/gh/gh-stack/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {

   vendorHash = "sha256-y+eTfmZTdSkHh943o/XtFrrMWv/lxvWekKUp/JKb0h4=";

+  subPackages = [ "." ];
+
   ldflags = [
     "-s"
     "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
```

This is a suggestion, not a blocker, because like you said it also restricts the `checkPhase`. To prevent that we'd also need:
```diff
@@ -36,6 +38,8 @@ buildGoModule (finalAttrs: {

   # some tests resolve branches through git and need to run inside a repository
   preCheck = ''
+    # subPackages also restricts the check phase, so reset it to run all tests
+    subPackages=()
     git init --quiet
   '';
```
