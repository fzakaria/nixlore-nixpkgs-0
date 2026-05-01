From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Fri, 01 May 2026 10:06:11 +0000
Message-ID: <514867.r4210785122@nixpkgs.nixlore.dev>
In-Reply-To: <514867@nixpkgs.nixlore.dev>
References: <514867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514867#pullrequestreview-4210785122
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

To fix the CI, you'll need to edit `pkgs/build-support/wasm-bindgen-cli/default.nix` like this:

```diff
diff --git a/pkgs/build-support/wasm-bindgen-cli/default.nix b/pkgs/build-support/wasm-bindgen-cli/default.nix
index c4688dfec76eb9..059c8c511b6589 100644
--- a/pkgs/build-support/wasm-bindgen-cli/default.nix
+++ b/pkgs/build-support/wasm-bindgen-cli/default.nix
@@ -37,6 +37,8 @@ rustPlatform.buildRustPackage {

   passthru.updateScript = nix-update-script { };

+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://wasm-bindgen.github.io/wasm-bindgen/";
     license = with lib.licenses; [
```

Please make a separate commit with the diff above, and ensure it is the first commit in this PR. You can name it something like `buildWasmBindgenCli: enable __structuredAttrs`.

Don't forget to address the other review comments as well.

Thanks for your contribution!
