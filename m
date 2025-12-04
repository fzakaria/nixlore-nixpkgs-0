From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 08:33:56 +0000
Message-ID: <466847.rc2588058646@nixpkgs.nixlore.dev>
In-Reply-To: <466847.rc2586991248@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev> <466847.rc2586991248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#discussion_r2588058646
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -84,6 +85,7 @@ buildPythonPackage rec {
>        python-aodhclient
>        python-barbicanclient
>        python-designateclient
> +      python-gnocchiclient

Gnocchi started as part of the OpenStack Telemetry project, serving as the database backend for Ceilometer.  
However, it was later spun off into a separate project.  

Despite this, Gnocchi remains the [recommended storage backend](https://docs.openstack.org/ceilometer/latest/install/install-base-ubuntu.html) for Ceilometer. I think most of cloud providers are Gnocchi for metrics storage 😄 

Additionally, the official OpenStack client documentation lists [Gnocchi’s command plugins](https://docs.openstack.org/python-openstackclient/latest/cli/plugin-commands/gnocchi.html).
IMO, all the plugins [here](https://docs.openstack.org/python-openstackclient/latest/cli/plugin-commands/index.html) could be added to openstackclient-full

This is why I believe it belongs here :smile:
