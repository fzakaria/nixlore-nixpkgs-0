From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 09:44:48 +0000
Message-ID: <432529.rc2266176736@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2265448238@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2265448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2266176736
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/streamingBackup.nix b/nixos/modules/contracts/streamingBackup.nix
> @@ -0,0 +1,184 @@
> [...]
> +            res = query("SELECT * FROM test")
> +            cmp_tables(res, table)
> +      '';
> +    };
> +  };
> +
> +  meta.buildDocsInSandbox = false;
> +}

Contracts are for communication between the consumer and provider, without the end user intervention. I see the file backup contract here only useful for the consumer to tell what files should be backed up or not. 

On the other hand, I see scheduling as the end user communicating with the provider directly. I could see a need for a common interface for scheduling though. So maybe a separate contract for that?

Now I could be wrong and there is a valid use case for the consumer having a say in the scheduling, I just did not cross it yet.
