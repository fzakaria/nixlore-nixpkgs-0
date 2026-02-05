From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: create user, group, dataDir only when users use default value
Date: Thu, 05 Feb 2026 09:15:21 +0000
Message-ID: <486488.c3852151294@nixpkgs.nixlore.dev>
In-Reply-To: <486488@nixpkgs.nixlore.dev>
References: <486488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486488#issuecomment-3852151294
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like an opinion. Could you justify this approach a little bit?

1. Default case optimization: When users rely on defaults, the system should "just work" with minimal configuration. Using systemd's StateDirectory provides automatic permission management and follows systemd best practices.
2. Custom configuration responsibility: When users override defaults (especially paths), they're making a conscious decision to manage that aspect themselves. They may have specific permission requirements, existing directory structures, or integration with other services that our module can't anticipate. If we tried to manage permissions for custom paths, we could:
    
    1. Conflict with existing directory permissions
    2. Override user's intentional permission schemes
    3. Create security issues by changing ownership of directories we shouldn't touch
