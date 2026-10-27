From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: load a potential system wide git config file
Date: Tue, 27 Oct 2026 16:58:16 +0000
Message-ID: <579716.patch.f526434cde9d@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716/commits/f526434cde9d4a128086f7752d091ac0a1f71ece
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git somehow only loads the system wide config in the install directory,
if one exists and then ignores /etc/gitconfig.

```
> git co
git: 'co' is not a git command. See 'git --help'.

The most similar commands are
        commit
        cp
        lock
```

```
> git -c include.path=/etc/gitconfig co
...
```
---
 pkgs/by-name/gi/git/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index f20fdd8eaf3e..7be70d786196 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -473,6 +473,9 @@ stdenv.mkDerivation (finalAttrs: {
     cat > $out/etc/gitconfig << EOF
     [credential]
       helper = osxkeychain
+    # load a potential system wide git config
+    [include]
+      path = /etc/gitconfig
     EOF
   ''
   + ''
