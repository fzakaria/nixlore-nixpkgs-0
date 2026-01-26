From: "TheConcierge" <TheConcierge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Mon, 26 Jan 2026 00:41:14 +0000
Message-ID: <482926.rc2726068974@nixpkgs.nixlore.dev>
In-Reply-To: <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2726068974
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [ "gpiodevice" ];
> +
> +  postInstall = ''
> +    # the build explicitly copies over these docs files, which cause collisions with other pimoroni repos
> +    # preserve the files (especially license), but move elsewhere
> +
> +    mkdir -p $out/share/doc/${pname}
> +    mkdir -p $out/share/licenses/${pname}

`pimoroni` explicitly includes these doc files in their build outputs, which caused collisions when installing these packages through a `devShell`. This is an attempt to solve it without upstreaming build changes or asking anybody who uses these packages to set ignore collisions (or whatever the option is). 

I felt weird outright deleting the license since the author explicitly added it in their build. I'm not sure if there is a better method, but this seemed to at least follow some form of convention. 

We can also go about this by patching out the docs files in the pyproject.toml or outright removing the files from the artifact, however those run the chance of upsetting the original author 🤷‍♂️ whatever makes the most since here, I'm up for.
