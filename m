From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSmartControl: error on launch
Date: Mon, 05 Jan 2026 23:53:14 +0000
Message-ID: <477289.c3712506859@nixpkgs.nixlore.dev>
In-Reply-To: <477289@nixpkgs.nixlore.dev>
References: <477289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477289#issuecomment-3712506859
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like gsmartcontrol might do some funny things with paths when it runs gspawn. I'm not great at reading C++, but looking at the code around https://github.com/ashaduri/gsmartcontrol/blob/dadfd60ed3f45e041ac7f014c9c71bec78a25ee0/src/applib/async_command_executor.cpp#L179 makes me think you might need to patch AsyncCommandExecutor::execute to do path lookup differently, since this is the only place I see gspawn.

EDIT: There's also a non async one that didn't show up in github search, that seems more likely given the console errors
