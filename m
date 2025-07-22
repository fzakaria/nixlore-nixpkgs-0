From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.omnom: test snapshot workflow
Date: Tue, 22 Jul 2025 13:19:04 +0000
Message-ID: <426121.rc2222512354@nixpkgs.nixlore.dev>
In-Reply-To: <426121.patch.1d47e296a0bf@nixpkgs.nixlore.dev>
References: <426121@nixpkgs.nixlore.dev> <426121.patch.1d47e296a0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426121#discussion_r2222512354
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom/default.nix b/nixos/tests/omnom/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      output = server.succeed("omnom create-token user addon")
> +      match = re.search(r"Token (.+?) created", output)
> +      assert match is not None, "Addon token not found"
> +      token = match[1]
> +
> +      server.wait_for_x()
> +      server.succeed(f"librewolf --new-window '{login_url}' >&2 &")
> +      server.wait_for_window("Omnom \u2014 LibreWolf")

I *think* just `"Omnom"` should work here too? `wait_for_window` doesn't look for an exact window title match IIRC, prolly abit nicer to not have to look for a UTF-8 character and the exact browser name.
