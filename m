From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: init at 1.2.4
Date: Thu, 14 Aug 2025 06:12:55 +0000
Message-ID: <432838.rc2275585899@nixpkgs.nixlore.dev>
In-Reply-To: <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
References: <432838@nixpkgs.nixlore.dev> <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432838#discussion_r2275585899
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    dbus
> +    openssl
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Not blocking, of course, but in the future, avoid [wide `with` scopes](https://nix.dev/guides/best-practices#with-scopes) in attribute sets. It's alright to repeat `lib.*` when you need it:
```nix
{
  meta = {
    license = lib.licenses.publicDomain;
    maintainers = with lib.maintainers; [ maintainer ];
  };
}
```
