From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sat, 24 Jan 2026 14:27:03 +0000
Message-ID: <480355.c3794745120@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3794745120
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the hardening is the problem, then we should modify the wpa_supplicant service to allow certs to be read everywhere, i.e. part of #427528 should be reversed. 
1. There is no proper error message saying what is going wrong
2. People coming from other distributions would have no idea what the issue is, as this functionality doesn't happen on their end

Or another thing we could do is at least modify the wpa_supplicant service to add an option to run it as privileged. If it breaks someones setup, it should not be enforced.
