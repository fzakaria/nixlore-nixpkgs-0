From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 19:29:54 +0000
Message-ID: <445544.r3264388456@nixpkgs.nixlore.dev>
In-Reply-To: <445544@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#pullrequestreview-3264388456
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes to systemd unit dependencies made me quite anxious, as I spent a lot of time tweaking them to resolve https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2601075090 . However, what you have done to move the dependency to the acme unit makes a lot of sense and should mean it continues to be race free :)

I imagine that httpd is also suffering from the exact same issue. In terms of ACME module config, httpd and nginx are largely identical. Not sure about caddy.

I do agree we should remove the enableReload option, but it can be in a follow-up change. httpd has no such option, and it is adding a lot of complexity to the module and to this PR in particular.

Also, thank you for adding a test!

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
