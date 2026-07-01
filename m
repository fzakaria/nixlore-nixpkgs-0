From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Wed, 01 Jul 2026 15:09:27 +0000
Message-ID: <537365.c4856738840@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4856738840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, perhaps I'm missing something, but why can't you load the client_secret_file with LoadCredential (i.e. `systemd.services.matrix-authentication-service.serviceConfig.LoadCredential`) and then specify `/run/credentials/matrix-authentication.service/whatever` for the key?

This is the way systemd intends this to be used, you don't have to worry about permissions since systemd makes sure the file from LoadCredential can be read inside the service and you don't lose any hardening.

EDIT: oh I see this is option 4. I don't see why you don't implement that yourself already (that's what the module system is good at after all!), but yeah that's my preference then.
