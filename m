From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups: unable to print after upgrade to 25.11, "A TLS fatal alert has been received"
Date: Tue, 02 Dec 2025 15:49:23 +0000
Message-ID: <467175.c3602720504@nixpkgs.nixlore.dev>
In-Reply-To: <467175@nixpkgs.nixlore.dev>
References: <467175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467175#issuecomment-3602720504
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I've tried is to write a client.conf like so:

```nix
  services.printing = {
      enable = true;
      clientConf = ''
          TrustOnFirstUse Yes
      '';
  };
```

After `nixos-rebuild switch`, there is still no client.conf:

```
$ cat /etc/cups/client.conf 
$
```

I cannot explain that.. 🤷
