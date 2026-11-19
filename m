From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Thu, 19 Nov 2026 13:54:36 +0000
Message-ID: <580909.rc4629695571@nixpkgs.nixlore.dev>
In-Reply-To: <580909.patch.b8e4c72032e3@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev> <580909.patch.b8e4c72032e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#discussion_r4629695571
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/block-catch/package.nix b/pkgs/by-name/bl/block-catch/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  # The Xcode canvas preview (#Preview) needs the PreviewsMacros plugin, which ships with Xcode and
> +  # not with the open-source toolchain; keep its body as a plain function (block/catch#6). The body
> +  # builds MainActor views, as the macro's closure did.
> +  postPatch = ''
> +    substituteInPlace Sources/Catch/Views/MainView.swift \
> +      --replace-fail '#Preview("Main View") {' '@MainActor private func mainViewPreview() -> some View {'
> +  '';

```suggestion
```

`open-apple-macros` provides a stub implementation of the Previews macros, so you can drop this.
