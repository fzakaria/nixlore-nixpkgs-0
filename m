From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Tue, 02 Jun 2026 16:02:38 +0000
Message-ID: <526515.c4604270844@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4604270844
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with ssh-agent with your commands and confirm it is now working 🎉 
So now the question is: what changed in NixOS modules that broke the following:
```nix
  programs.ssh = {
     enableAskPassword = true;
     startAgent = true;
     agentTimeout = "1h";
     agentPKCS11Whitelist = "${pkgs.opensc}/lib/opensc-pkcs11.so";
     extraConfig = ''
       PKCS11Provider ${pkgs.opensc}/lib/opensc-pkcs11.so
     '';
  };
```

I won't have much time until next week to diff the setups and debug.
