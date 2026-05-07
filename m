From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apex: init at 25.09
Date: Thu, 07 May 2026 15:26:37 +0000
Message-ID: <516546.rc3202647159@nixpkgs.nixlore.dev>
In-Reply-To: <516546.rc3202452595@nixpkgs.nixlore.dev>
References: <516546@nixpkgs.nixlore.dev> <516546.rc3202452595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516546#discussion_r3202647159
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +  disabledTests = [
> +    # RuntimeError: The tensor has a non-zero number of elements, but its data is not allocated yet.
> +    # torch.onnx._internal.exporter._errors.TorchExportError: Failed to export the model with torch.export.
> +    "test_layer_norm_export_cuda"
> +    "test_rms_export_cuda"
> +  ];
> +
> +  passthru.gpuCheck = apex.overridePythonAttrs {

Last time I tried it didn't work with `buildPythonPackage`.
