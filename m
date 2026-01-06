From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver: doesn't start
Date: Tue, 06 Jan 2026 13:01:45 +0000
Message-ID: <477209.c3714618458@nixpkgs.nixlore.dev>
In-Reply-To: <477209@nixpkgs.nixlore.dev>
References: <477209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477209#issuecomment-3714618458
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens i tested #477286. With this patch slimserver starts again but all plugins that rely on webservices seem not to work anymore (tidal plugin fails, podcasts fail and internet radio fail (even just navigating in the menu, without trying to play anything)).

I don't have debug log enabled yet, on info log i get these messages: 

Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:38:49.0016] Slim::Formats::XML::gotErrorViaHTTP (294) Error: getting http://opml.radiotime.com/Index.aspx?partnerId=16
Jan 06 13:46:21 chump slimserver[3115953]: Connect timed out: Inappropriate ioctl for device
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:38:49.0018] Slim::Plugin::InternetRadio::Plugin::_gotRadioError (71) Unable to retrieve radio directory: Connect timed out: Inappropriate ioctl for device
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:40:24.0014] Slim::Formats::XML::gotErrorViaHTTP (294) Error: getting http://opml.radiotime.com/Index.aspx?partnerId=16
Jan 06 13:46:21 chump slimserver[3115953]: Connect timed out:
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:40:24.0015] Slim::Plugin::InternetRadio::Plugin::_gotRadioError (71) Unable to retrieve radio directory: Connect timed out:
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:40:44.0349] Slim::Plugin::Analytics::Plugin::__ANON__ (99) Failed to report analytics: Connect timed out: Operation now in progress
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:43:19.0963] Slim::Formats::XML::gotErrorViaHTTP (294) Error: getting http://opml.radiotime.com/Index.aspx?partnerId=16
Jan 06 13:46:21 chump slimserver[3115953]: Connect timed out:
Jan 06 13:46:21 chump slimserver[3115953]: [26-01-06 13:43:19.0964] Slim::Plugin::InternetRadio::Plugin::_gotRadioError (71) Unable to retrieve radio directory: Connect timed out:

playing itself (from local media files) works fine. 

I'm not sure if this is related or if it's a different problem. But on nixos-unstable from about a week ago it worked fine.
