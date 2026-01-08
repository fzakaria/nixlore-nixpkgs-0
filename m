From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: explicitly set wantedBy for tlp-pd
Date: Thu, 08 Jan 2026 03:25:32 +0000
Message-ID: <477860.c3721720270@nixpkgs.nixlore.dev>
In-Reply-To: <477860@nixpkgs.nixlore.dev>
References: <477860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477860#issuecomment-3721720270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cvcore I just found this to be not so important, because the primary goal of tlp-pd is to provide a dbus interface, and systemd will trigger `tlp-pd.service` in case a dbus client requests on that interface.

For example, if you stop it with `systemctl stop tlp-pd`, and modify power profile with `tlpctl balanced`, you will see the service activated again.

So it doesn't seem to be a big deal to have it start on its own. Have you found this to be a problem for you?
