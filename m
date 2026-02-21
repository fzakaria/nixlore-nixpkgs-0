From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: allow socket db connection
Date: Sat, 21 Feb 2026 08:36:58 +0000
Message-ID: <492411.c3938458292@nixpkgs.nixlore.dev>
In-Reply-To: <492411@nixpkgs.nixlore.dev>
References: <492411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492411#issuecomment-3938458292
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, replacing
> 
> ```
> systemd.services.blocky.serviceConfig.RestrictAddressFamilies =
> from [ "AF_INET" "AF_INET6" ];
> to [ "AF_UNIX" ]; 
> ```

Thats not what I am suggesting though. I am using the module system to append the privilege, notice how I wrote "add this to your personal config". 

> is
> 
> * simple to understand

Probably not as long as we do not document this. Probably add the enable option. 
> * less code
> * less restrictive in general

> 
> Hardening against local sockets as soon AF_INET* is allowed provides no more real security guaranties at all.

While yes, the benefit is substantially demolished. We do need AF_INET* for upstream communication and can not live without it. We also need to listen on some TCP and Udp ports. We also need it to fetch blocklists. It currently makes no sense to restrict AF_INET

Restricting unix sockets does make some sense though as other services we might not want blocky to interact with like dbus run on Unix-sockets.

I have a sneaking suspicion this was written with/by an LLM.
