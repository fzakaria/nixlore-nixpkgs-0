From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Fri, 17 Jul 2026 10:42:10 +0000
Message-ID: <478616.c5002301826@nixpkgs.nixlore.dev>
In-Reply-To: <478616@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#issuecomment-5002301826
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated: this PR no longer touches sae_require_mfp.

The main fix here is `ieee80211w = 2` for wpa3-sae, which is what allows Windows 10/11 machines to connect on WPA3 APs. To keep the PR focused and unblock the merge on that point, I've removed the change to `sae_require_mfp` so it remains `mkDefault 1` as in master. sae_require_mfp can be discussed separately if needed.
