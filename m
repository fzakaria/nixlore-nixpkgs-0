From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 21:55:31 +0000
Message-ID: <552103.c7115098501@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7115098501
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I was just about to edit my comment, I just bumped my nixos-unstable-small input and now it built fine.

Holy f- that was SO EASY!

Config-wise, just a few (good) renames:
```diff
# services.stalwart.provision.urls
-            url = "https://<stalwart url>";
+            urls = ["https://<stalwart url>"];
# singletons.Http
-                useXForwarded = true;
+                clientIpSource = "xForwardedFor";
# objects.NetworkListener
-                    tlsImplicit = true;
+                    implicitTls = true;
# objects.Domain
-                    isEnabled = true;
+                    enable = true;
# EmailAlias for objects.Domain
-                        enabled = true;
+                        enable = true;
```Migration-wise, the provided `stalwart-migrate` tool worked flawlessly, even providing helpful warnings (running as root, I'd have `chmod`'ed it anyways to be sure), granted I have a simple setup with RocksDB. Steps are straightforward and explained well by the stalwart docs. Really happy with the process.
