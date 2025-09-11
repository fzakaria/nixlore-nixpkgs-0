From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] discord-rich-presence-plex: init at v2.15.0
Date: Thu, 11 Sep 2025 15:40:52 +0000
Message-ID: <440453.c3281500125@nixpkgs.nixlore.dev>
In-Reply-To: <440453@nixpkgs.nixlore.dev>
References: <440453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440453#issuecomment-3281500125
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you had this PR open on your fork's `master` branch, which may have caused confusion: the PR automatically closed when you force-pushed your master branch from 6f1613a3c581593e7cb1c43e26d12803ad7bafe7 to e52c82911eed6d0760560ae1d4624bb1917d8841.

As for the formatting issue, it looks like your commit (6f1613a3c581593e7cb1c43e26d12803ad7bafe7) was based on 6a61a266205a320689c61745a31a4fe275427ba5, a commit from May. This will pre-date a lot of our recent formatting and CI changes.

Locally, I checked out your commit, then I ran:
```
$ git fetch upstream
$ git rebase upstream/HEAD
```
...to rebase on the latest (non-fork) master branch. This assumes you have an `upstream` remote configured, as most people do:
```
$ git remote add upstream git@github.com:NixOS/nixpkgs.git
```
Once rebased, I was able to run `nix-shell --run treefmt`. This produced some errors that couldn't be auto-fixed:
```
ERRO formatter | editorconfig-checker[1]: failed to apply with options '[-disable-indent-size]': exit status 1

pkgs/by-name/di/discord-rich-presence-plex/package.nix:
        52: Trailing whitespace

1 errors found
```
which is caused by line 52 having trailing whitespace:
```
    runHook postInstall    
```
Fixing that whitespace allows running `nix-shell --run treefmt` again, which exits without error.

Locally, I amended your commit with the formatting changes. The final commit is:

Patch
```patch
From 7362f26dab85801710f82326d59386923e1237a1 Mon Sep 17 00:00:00 2001
From: hogcycle <nate@gysli.ng>
Date: Fri, 5 Sep 2025 11:35:13 -0400
Subject: [PATCH] discord-rich-presence-plex: init at v2.15.0

---
 .../di/discord-rich-presence-plex/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/di/discord-rich-presence-plex/package.nix

diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
new file mode 100644
index 000000000000..123a7ad1cfb5
--- /dev/null
+++ b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
@@ -0,0 +1,62 @@
+# nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+# https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
+python3.pkgs.buildPythonApplication rec {
+  pname = "discord-rich-presence-plex";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "phin05";
+    repo = "discord-rich-presence-plex";
+    rev = "v${version}";
+    sha256 = "sha256-dLCk7yeKw5NPgfm0N3jpWagY2F1vvh18ia3hgAOBaCE=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    plexapi
+    requests
+    websocket-client
+    pyyaml
+    pillow
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # because this project does not use setup-tools
+  dontBuild = true;
+  format = "other";
+  dontUseSetuptoolsBuild = true;
+  dontUseSetuptoolsCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/discord-rich-presence-plex
+    cp -r * $out/lib/discord-rich-presence-plex/
+
+    mkdir -p $out/bin
+    makeWrapper \
+    ${python3}/bin/python \
+    $out/bin/discord-rich-presence-plex \
+    --add-flags "$out/lib/discord-rich-presence-plex/main.py" \
+    --prefix PYTHONPATH : "$out/lib/discord-rich-presence-plex:$PYTHONPATH" \
+    --set DRPP_NO_PIP_INSTALL "true" # application specific, removes call to pip in script
+
+    runHook postInstall
+  '';
+
+  doCheck = false; # disable dependency injection for tests as we are not testing.
+  meta = {
+    homepage = "https://github.com/phin05/discord-rich-presence-plex";
+    license = lib.licenses.gpl3;
+    description = "Displays your Plex status on Discord using Rich Presence";
+    maintainers = with lib.maintainers; [ hogcycle ];
+  };
+}
-- 
2.50.1
```
You can use `git am` to apply that commit locally before creating a new PR.

Going forward, I would reccomend creating dedicated branches for your PRs, to avoid confusion when working with `master`. I'd also recommend basing those PR branches off of relatively recent commits on upstream's `master`.

When you open a new PR, I'll be happy to be pinged for review. I do see a few minor things in the diff I'd recommend changing, so to save time here's another commit that already has most of those changes applied:

Patch
```patch
From af65d9baf7d70ccb3c149e0984af2bf2339fc25a Mon Sep 17 00:00:00 2001
From: hogcycle <nate@gysli.ng>
Date: Fri, 5 Sep 2025 11:35:13 -0400
Subject: [PATCH] discord-rich-presence-plex: init at v2.15.0

---
 .../di/discord-rich-presence-plex/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/di/discord-rich-presence-plex/package.nix

diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
new file mode 100644
index 000000000000..e957226d7e3d
--- /dev/null
+++ b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "discord-rich-presence-plex";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "phin05";
+    repo = "discord-rich-presence-plex";
+    rev = "v${version}";
+    sha256 = "sha256-dLCk7yeKw5NPgfm0N3jpWagY2F1vvh18ia3hgAOBaCE=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    plexapi
+    requests
+    websocket-client
+    pyyaml
+    pillow
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # This project does not use setup-tools
+  dontBuild = true;
+  format = "other";
+  dontUseSetuptoolsBuild = true;
+  dontUseSetuptoolsCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/discord-rich-presence-plex
+    cp -r * $out/lib/discord-rich-presence-plex/
+
+    mkdir -p $out/bin
+    makeWrapper \
+    ${lib.getExe python3} \
+    $out/bin/discord-rich-presence-plex \
+    --add-flags "$out/lib/discord-rich-presence-plex/main.py" \
+    --prefix PYTHONPATH : "$out/lib/discord-rich-presence-plex:$PYTHONPATH" \
+    --set DRPP_NO_PIP_INSTALL "true" # application specific, removes call to pip in script
+
+    runHook postInstall
+  '';
+
+  # disable dependency injection for tests as we are not testing.
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/phin05/discord-rich-presence-plex";
+    license = lib.licenses.gpl3;
+    description = "Displays your Plex status on Discord using Rich Presence";
+    maintainers = with lib.maintainers; [ hogcycle ];
+  };
+}
-- 
2.50.1
```
