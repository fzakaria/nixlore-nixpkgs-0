From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Sat, 10 Oct 2026 09:34:35 +0000
Message-ID: <531687.c6096171905@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6096171905
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the update of bazel 9 (#541610), the vendor hashes needed to be updated. The AI agent found a few parts that were broken in the original patch so those are included in the new commits.

range diff
```bash
$ git range-diff \
     b0625c90ae7c..mozc-update-backup \
     b0625c90ae7c..mozc-update
1:  257c961713fc ! 1:  b40320ad223e mozc: 2.30.5544.102 -> 3.34.6239
    @@ pkgs/by-name/mo/mozc/package.nix
     +      buildInputs
     +      ;
     +    bazelArgs = bazelArgs true;
    -+    hash = "sha256-PDpQgTHcs9YE/HpSkMEsUPdQT3mxun058bVghjccAZ4=";
    ++    hash = "sha256-abLbGiGPm/EUBnolp9+mlTjkyZ8otwcE8MQIQtHWEZE=";
        };
     +in
     +stdenv.mkDerivation {
2:  8a291b2e6c68 ! 2:  943d6ddc7fb2 fcitx5-mozc: 2.30.5544.102 -> 3.34.6239
    @@ pkgs/by-name/fc/fcitx5-mozc/package.nix
     +      buildInputs
     +      bazelArgs
     +      ;
    -+    hash = "sha256-l3J2LyB95Scdz9GLC0YrPXg01jJK60woHVm3AdYQ31w=";
    ++    hash = "sha256-Qbm923murIovTk0BZoEENLWT/OV2rGCI6haEhf08W0M=";
        };
     +in
     +stdenv.mkDerivation {
3:  9136a358517e = 3:  b4e9fabd9634 jp-zip-codes: remove
4:  10c31f2f120a ! 4:  ddc340bebb5d emacs-mozc: init at 3.34.6239
    @@ Commit message
     
         Assisted-by: pi (OpenAI GPT-5.6-sol)
     
    + ## pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix ##
    +@@ pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix: let
    +           mozc = super.mozc.overrideAttrs (attrs: {
    +             postPatch = attrs.postPatch or "" + ''
    +               substituteInPlace src/unix/emacs/mozc.el \
    +-                --replace '"mozc_emacs_helper"' '"${pkgs.mozc}/bin/mozc_emacs_helper"'
    ++                --replace '"mozc_emacs_helper"' '"${pkgs.emacs-mozc}/bin/mozc_emacs_helper"'
    +             '';
    +           });
    + 
    +
      ## pkgs/by-name/em/emacs-mozc/package.nix (new) ##
     @@
     +{
    @@ pkgs/by-name/em/emacs-mozc/package.nix (new)
     +      buildInputs
     +      bazelArgs
     +      ;
    -+    hash = "sha256-FZiWgzqXa+0HZ/FG+GQUM6TV6DbiB48787Kdny8bmwg=";
    ++    hash = "sha256-WR2e1lYVwqwplBm6z39P0WaaIUzuY/9fcTMOw8BzL7o=";
     +  };
     +in
     +stdenv.mkDerivation {
5:  39ec9d3d2d5b ! 5:  84353800ed40 ibus-mozc: init at 3.34.6239
    @@ pkgs/by-name/ib/ibus-mozc/package.nix (new)
     +      buildInputs
     +      bazelArgs
     +      ;
    -+    hash = "sha256-l3J2LyB95Scdz9GLC0YrPXg01jJK60woHVm3AdYQ31w=";
    ++    hash = "sha256-Qbm923murIovTk0BZoEENLWT/OV2rGCI6haEhf08W0M=";
     +  };
     +in
     +stdenv.mkDerivation {
    @@ pkgs/by-name/ib/ibus-mozc/package.nix (new)
     +  strictDeps = true;
     +  __structuredAttrs = true;
     +
    ++  patches = [ ./renderer-path.patch ];
    ++
     +  env.USE_BAZEL_VERSION = bazel.version;
     +
     +  postPatch = ''
    @@ pkgs/by-name/ib/ibus-mozc/package.nix (new)
     +    substituteInPlace config.bzl \
     +      --replace-fail "/usr/lib/mozc" "${mozc}/lib/mozc" \
     +      --replace-fail "/usr" "$out"
    ++
    ++    # Server and tools live in mozc, but the candidate renderer lives here.
    ++    substituteInPlace base/system_util.cc \
    ++      --subst-var-by renderer_dir "$out/lib/mozc"
     +  '';
     +
     +  buildPhase = ''
    @@ pkgs/by-name/ib/ibus-mozc/package.nix (new)
     +  };
     +}
     
    + ## pkgs/by-name/ib/ibus-mozc/renderer-path.patch (new) ##
    +@@
    ++--- a/src/base/system_util.cc
    +++++ b/src/base/system_util.cc
    ++@@ -538,7 +538,7 @@ std::string SystemUtil::GetRendererPath() {
    ++   if (server_path.empty()) {
    ++     return "";
    ++   }
    ++-  return FileUtil::JoinPath(server_path, kMozcRenderer);
    +++  return FileUtil::JoinPath("@renderer_dir@", kMozcRenderer);
    ++ }
    ++ 
    ++ std::string SystemUtil::GetToolPath() {
    ++--- a/src/unix/ibus/mozc_engine.cc
    +++++ b/src/unix/ibus/mozc_engine.cc
    ++@@ -216,6 +216,5 @@ bool UseMozcCandidateWindow(const IbusConfig& ibus_config) {
    ++-  const std::string renderer_path =
    ++-      FileUtil::JoinPath(SystemUtil::GetServerDirectory(), "mozc_renderer");
    +++  const std::string renderer_path = SystemUtil::GetRendererPath();
    ++   if (absl::Status s = FileUtil::FileExists(renderer_path); !s.ok()) {
    ++     LOG(ERROR) << s;
    ++     return false;
    ++   }
    +
      ## pkgs/by-name/mo/mozc-ut/package.nix ##
     @@
        mozcdic-ut-place-names,
    @@ pkgs/by-name/mo/mozc/package.nix: let
     +      bazelArgs
            ;
     -    bazelArgs = bazelArgs true;
    --    hash = "sha256-PDpQgTHcs9YE/HpSkMEsUPdQT3mxun058bVghjccAZ4=";
    -+    hash = "sha256-SK87zyhYbdARJk1qSUURYdm2FMB/KIXEAtdwVDLqirI=";
    +-    hash = "sha256-abLbGiGPm/EUBnolp9+mlTjkyZ8otwcE8MQIQtHWEZE=";
    ++    hash = "sha256-lphaGnHOPFHAZDyrIH0gzBom7FQwI/Tai0bMRI6UbB8=";
        };
      in
      stdenv.mkDerivation {

```
