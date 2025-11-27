From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Thu, 27 Nov 2025 20:05:58 +0000
Message-ID: <465564.rc2569888382@nixpkgs.nixlore.dev>
In-Reply-To: <465564.patch.1f80447ba5a1@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev> <465564.patch.1f80447ba5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#discussion_r2569888382
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/undock
> +  '';
> +
> +  meta = with lib; {
> +    description = "Extract contents of a container image in a local folder";
> +    homepage = "https://crazymax.dev/undock/";
> +    license = licenses.mit;

```suggestion
  meta = {
    description = "Extract contents of a container image in a local folder";
    homepage = "https://crazymax.dev/undock/";
    license = lib.licenses.mit;
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
