From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update AppArmor policies
Date: Tue, 30 Sep 2025 22:40:37 +0000
Message-ID: <443245.r3286926886@nixpkgs.nixlore.dev>
In-Reply-To: <443245@nixpkgs.nixlore.dev>
References: <443245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245#pullrequestreview-3286926886
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good. I cherry-picked the patch and deployed it. My miniflux and mumble-server still work. :+1:

One things I noticed is the apparmor upstream and debian name some of their profiles. I am not sure, if there are any upsides beside "looks neat in `aa-status`".  But that can probably wait for another PR.

example aa-status output with and without profile name
Using `profile miniflux ${cfg.package}/bin/miniflux` instead of `profile ${cfg.package}/bin/miniflux`.
```
# aa-status                                                                                
apparmor module is loaded.    
3 profiles are loaded.           
3 profiles are in enforce mode.
   /nix/store/5ldc0zxgc1dqwjwis4a4xp0aicslnwr7-miniflux-2.2.13/bin/miniflux
   /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/{mumble-server,.mumble-server-wrapped}
   /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/{gitea,.gitea-wrapped}
0 profiles are in complain mode.                                                                          
0 profiles are in prompt mode.                                                                            
0 profiles are in kill mode.
0 profiles are in unconfined mode.
3 processes have profiles defined.
3 processes are in enforce mode.
   /nix/store/5ldc0zxgc1dqwjwis4a4xp0aicslnwr7-miniflux-2.2.13/bin/miniflux (1039) 
   /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/.mumble-server-wrapped (967) /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/{mumble-server,.mumble-server-wrapped}
   /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/.gitea-wrapped (1082) /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/{gitea,.gitea-wrapped}
0 processes are in complain mode.                                                                                                                                                                                   
0 processes are in prompt mode.                                                                                                                                                                                     
0 processes are in kill mode.                                                                             
0 processes are unconfined but have a profile defined.
0 processes are in mixed mode.
```
```
# aa-status
apparmor module is loaded.
3 profiles are loaded.
3 profiles are in enforce mode.
   /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/{mumble-server,.mumble-server-wrapped}
   /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/{gitea,.gitea-wrapped}
   miniflux
0 profiles are in complain mode.
0 profiles are in prompt mode.
0 profiles are in kill mode.
0 profiles are in unconfined mode.
3 processes have profiles defined.
3 processes are in enforce mode.
   /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/.mumble-server-wrapped (967) /nix/store/8lrq5w85cfqla893g9r80z4mnb4mi15w-murmur-1.5.735/bin/{mumble-server,.mumble-server-wrapped}
   /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/.gitea-wrapped (1082) /nix/store/rw6jm00ywd6mw298zjjfy5r8kji4c93l-forgejo-12.0.4/bin/{gitea,.gitea-wrapped}
   /nix/store/5ldc0zxgc1dqwjwis4a4xp0aicslnwr7-miniflux-2.2.13/bin/miniflux (98199) miniflux
0 processes are in complain mode.
0 processes are in prompt mode.
0 processes are in kill mode.
0 processes are unconfined but have a profile defined.
0 processes are in mixed mode.
```

Reviewed-by: tnias <tnias@users.noreply.github.com>
