From: "GBerghoff" <GBerghoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envdiff: init at 0.2.1
Date: Mon, 16 Nov 2026 00:05:22 +0000
Message-ID: <481387.c6903636643@nixpkgs.nixlore.dev>
In-Reply-To: <481387@nixpkgs.nixlore.dev>
References: <481387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481387#issuecomment-6903636643
X-GitHub-Login: GBerghoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kpbaks, upstream author here. v0.2.1 has been released since this was approved, so I built an updated version that also addresses @GaetanLepage's review comments (hardcode `envdiff` in the completions block, and use `finalAttrs.src.tag` for `changelog`). It builds against nixos-unstable, `versionCheckHook` passes, and bash/fish/zsh completions install.
```diff
-  version = "0.2.0";
+  version = "0.2.1";
@@
-    hash = "sha256-tV+EPSW2pojRZdGoQxBVZ5n2I+BnStj4DLdN7k9Py+A=";
+    hash = "sha256-0XOUk9C5xOM+4530HoU43yfAnSW/Uw1MMln8DJI/fWc=";
   };
 
-  vendorHash = "sha256-602hi6RR8hpxb9htAE8jZUHClRpss6armnKfz4Rg3fs=";
+  vendorHash = "sha256-FQBp6kd/rOKdfleOrfW/gEbyTjGQhdDKhkFvLFFqyq0=";
@@
-    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
-      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
-      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
-      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)
+    installShellCompletion --cmd envdiff \
+      --bash <($out/bin/envdiff completion bash) \
+      --fish <($out/bin/envdiff completion fish) \
+      --zsh <($out/bin/envdiff completion zsh)
@@
-    changelog = "https://github.com/GBerghoff/envdiff/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/GBerghoff/envdiff/releases/tag/${finalAttrs.src.tag}";
```
Could you apply this when you get a chance (and retitle to `envdiff: init at 0.2.1`)? Since it's already approved, it should be ready to merge after that. Thanks for packaging it!
