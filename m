From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Tue, 05 May 2026 14:21:32 +0000
Message-ID: <515498.c4380190632@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#issuecomment-4380190632
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! I learned the existence of `packagesFromDirectoryRecursive`, very useful.

> So should we copy the plugins to netbox_4_4, to use the correct versions for the current netbox version on nixpkgs-25.11 or do we ignore this, as it's being upgraded to netbox_4_5 in a few weeks anyway?

Nah, I don't think we need to do this.

The NetBox 4.4 package is marked as EOL, and the only reason we have multiple version of NetBox in nixpkgs is because I couldn't find a proper way to communicate to the user "be careful when doing this major NixOS upgrade, you might need to manually migrate some of your NetBox data". The current implementation requires the user to change the value of `services.netbox.package` to acknowledge that there's a breaking change.
