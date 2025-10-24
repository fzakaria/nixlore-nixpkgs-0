From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Fri, 24 Oct 2025 17:20:55 +0000
Message-ID: <454600.c3444168926@nixpkgs.nixlore.dev>
In-Reply-To: <454600@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#issuecomment-3444168926
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the module to implement my suggestion b).

In short the options in service.nylon-wg.node will be compiled into a yaml file.
The key can be either specified as a string or an absolute path.  
If it is a string it will be incorporated in the generated yaml and stored to the nix store.

In the systemd service an ExecStartPre is used to concatenate the generated yaml with key by appending "key: ${content_of_file}" and storing it in the runtime folder for the service from where it is fed into nylon.
