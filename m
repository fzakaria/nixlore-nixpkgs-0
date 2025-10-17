From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 04:29:43 +0000
Message-ID: <452799.c3413835228@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413835228
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found something: it seems like without `mkForce` the `ProcSubset` option is not set correctly. Very puzzling since I copied the serviceConfig from the source into my module and it worked there as well, so I diffed the file on disk and here it is:
(stock being the service unmodified)

```diff
--- k1.service	2025-10-16 21:20:16.511236319 -0700
+++ k2-stock.service	2025-10-16 21:22:01.659946582 -0700
@@ -18,7 +18,7 @@
 PrivateDevices=true
 PrivateTmp=true
 PrivateUsers=true
-ProcSubset=all
+ProcSubset=pid
 ProtectClock=true
 ProtectControlGroups=true
 ProtectHostname=true
```

And it works when it's set to `all`, ~but why isn't set to that when using the module is beyond me.~

Hmmm, here's why:

```
error: The option `systemd.services.komga.serviceConfig.ProcSubset' has conflicting definition values:
     - In `/nix/store/lvx7qn6l7bbmq354d188ik8s06lmzg4s-source/nixos/modules/services/web-apps/komga.nix': "pid"
     - In `/nix/store/jaskkavbnwnif91g63w2vhapam6xgljr-source/modules/infra/media/komga.nix': "all"
     Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

I am looking at Github and that says `all`.  😕 

But yeah, this appears to be the option that's giving trouble. From what little I've read about it since, I would assume the JVM is using /proc in some way to detect IPv6 support (maybe checking `/proc/net/if_inet6`), failing that and then trying to resolve my host over v4 which would indeed fail since it has no A record. What's puzzling is that is fixed on master (apparently because of something else?) and I'm seeing this here.
