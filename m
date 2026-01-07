From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: windows 10/11 compatibility
Date: Wed, 07 Jan 2026 10:47:22 +0000
Message-ID: <476695.c3718299432@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695#issuecomment-3718299432
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see https://learn.microsoft.com/en-us/answers/questions/5535551/windows-11-unable-to-form-wi-fi-7-connection-using has some insightful context.

In particular:

> If the AP only offers WPA2-CCMP and no PMF, Windows drops back to 802.11ax by design.

 (note that PMF == MFP)

My wifi-fu is weak, but it sounds like that might be suggesting that Windows 11 requires at least: WPA3 || PMF || Wifi < 7. Can you share your `services.hostapd` to see why Windows 11 clients might be unable to connect?
