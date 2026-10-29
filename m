From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Refusing to evaluate package 'lsfg-vk-2.0.0'
Date: Thu, 29 Oct 2026 13:03:19 +0000
Message-ID: <580456.c6497427572@nixpkgs.nixlore.dev>
In-Reply-To: <580456@nixpkgs.nixlore.dev>
References: <580456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580456#issuecomment-6497427572
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. I'll add an override flag to enable lsfg-vk support in bottles when I get home.

In the meantime, you can use this to allow it's evaluation:
```nix
nixpkgs.config = {
  allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "lsfg-vk" ];
};
```

EDIT: Opened https://github.com/NixOS/nixpkgs/pull/580630
