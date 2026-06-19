From: "btlogy" <btlogy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab: security issues < 18.11.5
Date: Fri, 19 Jun 2026 08:14:29 +0000
Message-ID: <530990.c4749747900@nixpkgs.nixlore.dev>
In-Reply-To: <530990@nixpkgs.nixlore.dev>
References: <530990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530990#issuecomment-4749747900
X-GitHub-Login: btlogy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to understand why the patch is available in `25.11` and `unstable` since a while and has not yet landed in `26.05` (the last hydra build seems to be successful - edit: or not, I'm confused now).
For once that I've managed to upgrade our server in time, I wonder if I should not have waited a bit longer. 😢 

Meanwhile, we will be dropping POST request sent to `/api/graphql` on the suspicion that it widely is abused via [CVE-2026-7250](https://nvd.nist.gov/vuln/detail/CVE-2026-7250) and responsible for the DoS of our server, ending up with this kind of error in the logs of gitlab:

```
bundle[1635]: Error during failsafe response: Too many open files @ rb_sysopen - /nix/store/15zp0mgih8gvm05wja7ay5gx974igbnm-gitlab-18.11.4/share/gitlab/public/500.html
```

Maybe that will be useful for anyone else waiting for the patch (cause I have not found much info about those vulnerability in GitLab own repo).
