From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: dhcp4-server not compiled with mysql support
Date: Thu, 04 Dec 2025 15:55:35 +0000
Message-ID: <466833.c3612937678@nixpkgs.nixlore.dev>
In-Reply-To: <466833@nixpkgs.nixlore.dev>
References: <466833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466833#issuecomment-3612937678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still provide these hooks, so I wonder if they now need to be loaded differently.
```
lib/kea/hooks/libdhcp_mysql.so
lib/kea/hooks/libdhcp_pgsql.so
```
And indeed, this seems to be the case:

https://github.com/user-attachments/assets/851f47f1-fc9c-4028-82fa-4e05f45a2547

https://kea.readthedocs.io/en/kea-3.0.0/arm/dhcp4-srv.html#:~:text=Since%20Kea%2E2%2E7%2E4%2C%20the%20libdhcp%5Fmysql%2Eso%20hook%20library%20must%20be%20loaded%20in%20order%20to%20store%20leases%20in%20the%20MySQL%20Lease%20Database%20Backend%2E%20Specify%20the%20lease%20backend%20hook%20library%20location
