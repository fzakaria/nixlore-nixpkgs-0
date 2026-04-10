From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: synchronize config sync yamls from src into drupal state dir
Date: Fri, 10 Apr 2026 13:57:09 +0000
Message-ID: <508427.c4224253673@nixpkgs.nixlore.dev>
In-Reply-To: <508427@nixpkgs.nixlore.dev>
References: <508427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508427#issuecomment-4224253673
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

Ok, I found the issue. 

The test site I was using had a config export that made it so i could build this feature and make sure those files were getting copied properly. However, having config in the config sync directory signals to the website that an installation already exists. I was using a VM to spin up a new NixOS instance for each rebuild, so when you actually go to try and install the website, you would get an error because the site would see that config exists in the config sync directory, but there would be no database that actually had the data where it was expecting to find it.

That's probably going to turn into a lesson for the wiki. I'll need to tell admins to install their website first, and then export the config on the NixOS system so they can capture it and add it to their git repo, or that they should make sure to copy over a working DB before they attempt to install a site that already has config. Overall, pretty common sense stuff, but worth a note anyway.

Anyway, I think we're good to go on this PR.
