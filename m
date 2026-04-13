From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotools: collision with gopls with modernize
Date: Mon, 13 Apr 2026 11:28:36 +0000
Message-ID: <509480.c4236024945@nixpkgs.nixlore.dev>
In-Reply-To: <509480@nixpkgs.nixlore.dev>
References: <509480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509480#issuecomment-4236024945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> home.packages = [

That is from home-manager and a home-manager bug. environment.systemPackages or users.users.NAME.packages just log a warning. Unfortunately there is not a good way to solve this, gopls requires modernize to function properly but it is technically also a part of gotools. I could make gopls require gotools but gotools is pretty big 264 MB. 

We could move modernize to a separate output but gopls probably may require its exact version but I would risk that.
