From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Fri, 21 Aug 2026 19:41:28 +0000
Message-ID: <554929.c5374487946@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5374487946
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there appear to be two problems:
- It appears to be trying to run the `conftest.sh` script from the `src` folder. Since that is the `modsrc` output this means it is trying to create a directory in a read-only folder.
  - Before c7dfcad894b8b44ae78950b7bb6a7867267d4a05 this worked because the driver was unpacked and compiled immediately, so the source was already writable.
- If I patch then it fails because the build appears to require `root`
  - This appears to be because it is executing the default make target.
  - The builder uses `buildTargets = [ "modules" ];` but the builder used to call `module` and furthermore `buildTargets` does not appear to be a variable that gets used....

I'm honestly not sure how this wasn't caught while testing.
