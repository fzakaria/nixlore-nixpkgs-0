From: "storytyler" <storytyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insecure allow requires versioned package name.
Date: Thu, 19 Mar 2026 18:02:12 +0000
Message-ID: <500776.c4092190623@nixpkgs.nixlore.dev>
In-Reply-To: <500776@nixpkgs.nixlore.dev>
References: <500776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500776#issuecomment-4092190623
X-GitHub-Login: storytyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried several variations on that config including:

...
    openclaw 
  ];
  nixpkgs.config.permittedInsecurePackages = [
    "openclaw-bin-unwrapped-${openclaw.version}"
    "openclaw-bin-${openclaw.version}"
  ];
} 

which fails with openclaw as an undefined variable

and tried dropping the '-$' with:

  nixpkgs.config.permittedInsecurePackages = [
    "openclaw{openclaw.version}"
  ];

which returns the the direction to specify the package version in the permitted insecure packages.

The only thing that seems to work is: 

  nixpkgs.config.permittedInsecurePackages = [
    "openclaw-2026.3.12"
  ];

Not sure if I'm just not doing it right, if this is a linux/darwin issue since I am not on a mac, or if this method just doesn't work for openclaw.
