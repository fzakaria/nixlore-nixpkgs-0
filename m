From: "chenxiaolong" <chenxiaolong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: can't login or create local account with the 10.1.X
Date: Thu, 19 Mar 2026 17:46:38 +0000
Message-ID: <498025.c4092094085@nixpkgs.nixlore.dev>
In-Reply-To: <498025@nixpkgs.nixlore.dev>
References: <498025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498025#issuecomment-4092094085
X-GitHub-Login: chenxiaolong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you mention that pinning Unifi, MongoDB, and Java isn't sufficient, any chance you're connecting to Unifi via a Caddy reverse proxy? I had ran into the exact same symptoms and it turns out it was caused by Caddy 2.11 introducing a breaking change with how the `Host` header is passed to the upstream servers. Pre-2.11 would pass in the original `Host` header from the client. 2.11 now sets it based on the proxy URL specified in `Caddyfile`.

The error happens because Unifi expects the `Host`, `Origin`, and `Referer` headers to all reference the same hostname and port or else it returns 403.

In case this is what you're running into, adding `header_up Host {hostport}` to the Caddy config (https://caddyserver.com/docs/caddyfile/directives/reverse_proxy#https) should fix it.
