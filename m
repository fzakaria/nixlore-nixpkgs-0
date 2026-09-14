From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Mon, 14 Sep 2026 13:10:42 +0000
Message-ID: <553728.c5664494443@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#issuecomment-5664494443
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the checks added in https://github.com/NixOS/nixpkgs/commit/4c9db6cedbb2db0d454c1434f9e65f27259240f6 also break when using `containers.<name>.path` instead of `.config`, as then those attributes are not defined at all but the assertions attempt to access their values, e.g.

~~~nix
{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = {nixpkgs, ...}: {
    nixosConfigurations.test = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ {

        boot.loader.grub.enable = false;
        fileSystems."/".fsType = "a";
        fileSystems."/".device = "a";

        containers.blahaj.path = nixpkgs.lib.nixosSystem {
          system="x86_64-linux";
          boot.isContainer = true;
        };
      } ];
    };
  };
}
~~~

likewise produces

~~~
error:
       … while calling the 'head' builtin
         at /nix/store/4pfn6lirlas4j97dirdkkarwf8rkhs8n-source/lib/attrsets.nix:1729:13:
         1728|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1729|             head values
             |             ^
         1730|           else

       … while evaluating the attribute 'value'
         at /nix/store/4pfn6lirlas4j97dirdkkarwf8rkhs8n-source/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `containers.blahaj.config' was accessed but has no value defined. Try setting the option.
~~~

It would probably be best to qualify any assertions checking values in `cfg.config` with a check on whether that's defined at all (of course a container using `cfg.path` might still be misconfigured, but I think we cannot check for that and just have to trust users not to mess things up in this case)
