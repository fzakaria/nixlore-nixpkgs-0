From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Tue, 23 Sep 2025 13:58:46 +0000
Message-ID: <440932.c3324144862@nixpkgs.nixlore.dev>
In-Reply-To: <440932@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#issuecomment-3324144862
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooof, [XKCD 1172](https://xkcd.com/1172/) moment. This broke my setup where I would mostly use my wifi with IWD, except when I want a [hostapd-nolar with WiFi 6](https://gist.github.com/iffa/290b1b83b17f51355c63a97df7c1cc60) where I would `nmcli device set wlan0 managed false && systemctl stop iwd && nmcli c up bridge-br0 && nmcli c up bridge-slave-eno1 && systemctl start hostpad`. Thankfully, I haven't been playing with VR. Weird concidence, @rnhmjoj commented on that hostapd-nolar gist.

Don't worry I'll find a solution, and if I needed it really fast I'll use a patched nixpkgs for the assertion to check hostapd `wantedBy` instead.
