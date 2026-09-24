From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 24 Sep 2026 03:03:43 +0000
Message-ID: <535319.c5806701711@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5806701711
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added an enroll key, but it's not being successfully used.

in the logs I can see:
```
wrz 24 02:57:47 vplansec crowdsec-setup[1389]: Enrolling to the online console...
wrz 24 02:57:47 vplansec crowdsec-setup[1539]: Error: cscli console enroll: the Central API (CAPI) must be configured with 'cscli capi register'
```

I do not understand that, as when I manually issue:

```
# cscli capi register 
INFO Successfully registered to Central API (CAPI) 
url: https://api.crowdsec.net/
login: xxx
password: xxx
```

everything apparently works. I suppose there is something wrong with file permissions/structure? After registering like above, I still see this:

```
# cscli capi status
Error: cscli capi status: the Central API (CAPI) must be configured with 'cscli capi register'
```
