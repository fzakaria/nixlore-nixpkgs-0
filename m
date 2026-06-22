From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: re-add declarative admin user creation (secure initial deployment)
Date: Mon, 22 Jun 2026 20:35:39 +0000
Message-ID: <531040.c4772818825@nixpkgs.nixlore.dev>
In-Reply-To: <531040@nixpkgs.nixlore.dev>
References: <531040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531040#issuecomment-4772818825
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(aside from SSO) the first thing is, their installation method is not as ergonomic as plausible, it look like this (from https://swetrix.com/docs/install-script):
```js
<script src="https://swetrix.org/swetrix.js" defer></script> // you can't change this, or you have to proxy the script to your own domain
<script>
  document.addEventListener("DOMContentLoaded", function (
    // iirc they have arguments in here pointing to your instance
  ) {
    swetrix.init("YOUR_PROJECT_ID");
    swetrix.trackViews();
  });
</script>

<noscript>
  <img
    src="https://api.swetrix.com/log/noscript?pid=YOUR_PROJECT_ID" // this points to your instance
    alt=""
    referrerpolicy="no-referrer-when-downgrade"
  />
</noscript>
```
if you want to serve everything under your domain, you will have to setup a proxy for the analytics script (also seems bigger than plausible's)

and there are bugs in the plausible zip import in clickhouse (seems to be due to async writes?), it would just be stuck at "Pending" state for days and I'm too lazy to open an issue on this

For custom events like outbound click and file downloads, those are directly built into plausible with a one-liner, whereas in swetrix you need to modify preexisting site code to attribute those events

And there are few nits like their js code for some reason doesn't allow you to bind to a ipv6 loopback redis instance, and the api server hard coded to bind to 0.0.0.0 with no config knob (so i had to patch it...), etc.

in case anyone's curious how the packaging and module looks like, i dropped it in https://github.com/stepbrobd/inc/commit/ed0b93cfdc60c10400216c60debc09804a85f32f
