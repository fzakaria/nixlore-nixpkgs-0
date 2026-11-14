From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Sat, 14 Nov 2026 21:27:26 +0000
Message-ID: <584791.c6884456345@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6884456345
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured that when the certificates were blacklisted in the hotfix https://github.com/NixOS/nixpkgs/pull/576390, qtwebengine correctly stopped trusting these emudhra certificates. Later, `cacert` was updated (f903b88037954e42a165c27b686201c2f242ae28) and some of the blacklist entries removed. After this, qtwebengine started trusting again the certificates.

This is why I couldn't reproduce the issue (I was still using the older cacert with the blacklist), but I still don't understand exactly what's going on.

Anyway, I just tested that with the latest qtwebengine release (1.640.0 #587672) all the emudhra certificates are distrusted.
