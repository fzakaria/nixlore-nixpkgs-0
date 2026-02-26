From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-mdns: mDNS hostname resolution fails when loaded via nsncd
Date: Thu, 26 Feb 2026 18:34:13 +0000
Message-ID: <494438.c3968461428@nixpkgs.nixlore.dev>
In-Reply-To: <494438@nixpkgs.nixlore.dev>
References: <494438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494438#issuecomment-3968461428
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a glibc bug. The getaddrinfo call in the nscd protocol cannot return the scope identifier, so that info gets lost when querying over ns(n)cd. It's the same with glibc-nscd.
