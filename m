From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disktui: init at 1.2.0
Date: Fri, 05 Dec 2025 01:58:35 +0000
Message-ID: <467941.rc2591161239@nixpkgs.nixlore.dev>
In-Reply-To: <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
References: <467941@nixpkgs.nixlore.dev> <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467941#discussion_r2591161239
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktui/package.nix b/pkgs/by-name/di/disktui/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-CBSd/zeThyhmsaKx8Pg+u14QEQVq5nPLcRKet9n8WC8=";
> +
> +  meta = with lib; {
> +    description = "TUI for disk management on Linux";
> +    homepage = "https://github.com/Maciejonos/disktui";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Inarizxc ];
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
  meta = {
    description = "TUI for disk management on Linux";
    homepage = "https://github.com/Maciejonos/disktui";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ Inarizxc ];
    platforms = lib.platforms.linux;
    mainProgram = "disktui";
  };
```
and ofc limit the program to Linux (it doesn't need to evaluate on Darwin), and the only executable must be set as mainProgram
