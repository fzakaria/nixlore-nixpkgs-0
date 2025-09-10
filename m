From: "localstorm" <localstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Wed, 10 Sep 2025 03:46:22 +0000
Message-ID: <438765.c3273217563@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3273217563
X-GitHub-Login: localstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for response, @pyrox0, a couple of questions:

1. Do you expect updates simply working just fine after patch is available, or users will have do something out of ordinary, like delete tailscale, update kernel, reboot, add tailscale back?
2. I agree tests are useful, but some code like this can help striking the balance:

```
testWhichBreaksOnCertainKernelAndWorksInGeneral() {
     if (kernelVersion = 'x.y.z') {
          print("Ignoring test for a broken kernel" );
          return;
    }  
    // Test as normal
}
```

It's a short term story, but the thing is: we already run that Kernel and we already have tailscale installed which would fail to build, but because kernel update happened without tailscale rebuild, it was let through and now something which this test is meant to prevent already happened. However, because we are on this Kernel, we might not be able to install other updates as they happen. Not sure what's the benefit of that.
