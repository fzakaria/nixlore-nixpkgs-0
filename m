From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Wed, 18 Feb 2026 22:20:01 +0000
Message-ID: <476425.c3923511419@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3923511419
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case ModemManager seems to fumble my fibocom or something. Can't really speak for it since it's usually designed to work over pcie.

I don't know how much what i am going to share is going to be helpful for you due to your setup without pcie, but I am sharing it here anyway.

For me, setting up the modem for the first time was the hard part. I used ChatGPT to help me there with the commands. There like 20 steps. Mostly use NetworkManager, but some parts require ModemManager. On successive boots, I only had to enter:

```
run0 systemctl start ModemManager
run0 mmcli -i 0 --pin 123456
```

and remember to run

```
run0 systemctl stop ModemManager
```

before suspend. However, if you add the 2-line snippet i posted in my previous comment to your nixos config, you only have to run

```
run0 mmcli -i 0 --pin 123456
```

as soon as you log in case your SIM needs a password; otherwise you can skip this command.

Note that I am using `-i 0` because my modem always gets set to 0. If nothing is found, you can check the SIM index with `mmcli -L` and use that index instead.
