From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niquests: fix build on darwin
Date: Sat, 07 Mar 2026 09:45:52 +0000
Message-ID: <497310.c4016115386@nixpkgs.nixlore.dev>
In-Reply-To: <497310@nixpkgs.nixlore.dev>
References: <497310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497310#issuecomment-4016115386
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
[...]

it looks that all the packages are failing on Darwin for a while. It works flawlessly on *-linux

currently caldav/calendar-cli (aarch64-darwin) fails (example) on: 
```
radicale:server.py:326 cannot create server socket on '[::1]:5232': [Errno 1] Operation not permitted
radicale:server.py:326 cannot create server socket on '127.0.0.1:5232': [Errno 1] Operation not permitted

```


both packages (caldav/calendar-cli) needs a `__darwinAllowLocalNetworking = true;` to allow binding to localhost. 

should I make a PRs for caldav/calendar-cli - but it will fail until the niquests will pass the tests and builds sucessfully.  

this is not a case in niquests - it tries to make a connection using the default interface not the localhost. it throws a PermissionError (since it is forbidden). This is why I added the tests/test_rate_limiters.py" to disabledTestPaths (to skip them as they will fail on Darwin). 

Please advise, what I can do ((-;
