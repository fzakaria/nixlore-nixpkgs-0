From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Wed, 10 Sep 2025 07:08:59 +0000
Message-ID: <441555.rc2335777836@nixpkgs.nixlore.dev>
In-Reply-To: <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev> <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#discussion_r2335777836
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Manage WhatsApp .crypt12, .crypt14 and .crypt15 files.";
> +    mainProgram = "wadecrypt";
> +    homepage = "https://github.com/ElDavoo/wa-crypt-tools";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ kmein ];
> +  };

```suggestion
  meta = {
    description = "Manage WhatsApp .crypt12, .crypt14 and .crypt15 files";
    mainProgram = "wadecrypt";
    homepage = "https://github.com/ElDavoo/wa-crypt-tools";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ kmein ];
  };
```
1. `with lib` before attrsets was abused to death in the past and is now frowned upon (`with` before lists is fine)
2. no punctuation at the end of `meta.description` (`meta.longDescription` is fine) 
3. license is gpl3Plus: https://github.com/ElDavoo/wa-crypt-tools/blob/0c92577e3b40a5468ab49551bec84ea3adafcd33/pyproject.toml#L23
