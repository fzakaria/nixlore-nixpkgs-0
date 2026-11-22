From: "NyanCatTW1" <NyanCatTW1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devin-{cli,desktop}: bump
Date: Sun, 22 Nov 2026 05:01:05 +0000
Message-ID: <590137.c7074506059@nixpkgs.nixlore.dev>
In-Reply-To: <590137@nixpkgs.nixlore.dev>
References: <590137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590137#issuecomment-7074506059
X-GitHub-Login: NyanCatTW1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec FYI: It seems like `https://windsurf-stable.codeiumdata.com/linux-x64/stable/c3f852dad740063cc1773032aefce24eb5acf833/Devin-linux-x64-3.14.30819.tar.gz` is now returning 404 too
nix log /nix/store/7y4p8y37my0hvq6gfvsj6dx5zdrwq7xx-Devin-linux-x64-3.14.30819.tar.gz.drv
```
trying https://windsurf-stable.codeiumdata.com/linux-x64/stable/c3f852dad740063cc1773032aefce24eb5acf833/Devin-linux-x64-3.14.30819.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download Devin-linux-x64-3.14.30819.tar.gz from any mirror
```
I could not open an Issue since `https://hydra.nixos.org/search?query=devin-desktop` keeps timing out, so I couldn't find Hydra job id:
Hydra 500 error
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%devin-desktop%', 2='10'] at /nix/store/5pvh70k68r2aqnsacirzfci7y5xdhgwn-hydra-0.1.20261118.02f5417/libexec/hydra/lib/Hydra/Controller/Root.pm line 643

As of posting the newest version is now `Devin-linux-x64-3.14.30833.tar.gz`. I didn't check if CLI still builds
