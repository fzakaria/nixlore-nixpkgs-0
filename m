From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 11:55:54 +0000
Message-ID: <530025.rc3812709736@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3812709736
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/package.nix b/pkgs/by-name/ne/netbox_4_6/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  patches = [
> +    ./custom-static-root.patch
> +    # TODO: check if change is applied upstream before upgrading to NetBox v4.6
> +    (fetchpatch2 {
> +      name = "upgrade-django-tables2-v3.0.patch";
> +      url = "https://github.com/netbox-community/netbox/commit/d57346d9f0eef8126eafcd5033ea43864faeaf0d.patch";
> +      hash = "sha256-6/wdd8wDVT4eqDKMNx8tmoPTDvw8OE7atf9nzg3LZzk=";
> +    })

According to the comment and [according to Github](https://github.com/netbox-community/netbox/commit/d57346d9f0eef8126eafcd5033ea43864faeaf0d), this patch should already applied. Can it be removed?
