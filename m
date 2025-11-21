From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: enable firewalld support
Date: Fri, 21 Nov 2025 03:15:22 +0000
Message-ID: <463498.c3561140423@nixpkgs.nixlore.dev>
In-Reply-To: <463498@nixpkgs.nixlore.dev>
References: <463498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463498#issuecomment-3561140423
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you also have to add `services.firewalld.packages = [ networkmanager ];` to networkmanager module, to make https://github.com/NetworkManager/NetworkManager/blob/main/data/nm-shared.xml work?

Regarding the zone, I think having it may be better than not having it, as it should be the default behavior on other distros as well, e.g. fedora. If some users complaint about this later, we can discuss how to improve it. Having the zone file at least opens dhcp and dns port for us so users don't have to look for it.
