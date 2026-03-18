From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Wed, 18 Mar 2026 15:02:02 +0000
Message-ID: <500692.rc2954083768@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r2954083768
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "OBD Auto Doctor";
> +      desktopName = "OBD Auto Doctor";
> +      comment = "OBD Car Diagnostics Software";
> +      icon = "obdautodoctor";
> +      exec = ".obdautodoctor-wrapped";

```suggestion
      exec = "obdautodoctor";
```
`.obdautodoctor-wrapped` is the binary itself, without the modifications. `obdautodoctor` is the shell script that applies the wrapping and then runs the binary, and what you actually want.
