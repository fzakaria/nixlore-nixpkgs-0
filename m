From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sat, 30 May 2026 00:37:30 +0000
Message-ID: <490985.c4580935010@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4580935010
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my 2 cents:

Current implementation:
```nix
options.services.traefik = {
  enable = true;
  package = pkgs.package;
  install = {
    file = "/path/to/file";
    settings = {...};
  };
  routing = {
    file = "/path/to/file";
    settings = {...};
    dir = "/path/to/dir";
    files = {
      "file1" = {
        settings = {...};
      };
    };
  };
  localPlugins = [ pkgs.plugin];
  dataDir = "/path/to/dir";
  user = "username";
  group = "groupname";
  supplementaryGroups = ["extragroup"];
  environmentFiles = ["/path/to/file"];
}
```

Implementation notes:
- Options directly under `routing` or `install` could be considered "vendored" options - they add extra glue to make the module feel better to use
  - example: declaring `routing.settings` will create an entry in `install.settings.providers.file.filename` which points to the relevant file
- Vendored options should **almost always** have an "off" switch - if there's an assumption made by the vendor logic that causes an issue with someone's setup, they should be able to fix it without requiring a change in the module.
  - It can be very frustrating as a user to have an issue with a module and not be able to do anything about it - PRs can't always be merged immediately, maintainers may not be available, and (in the case of packages) it can take a while for a merged PR to show up in `unstable` or the current release branch due to CI.
  - Taking the time to ensure an off switch is available means that even if a maintainer doesn't have time to draft and merge a proper fix, they can still provide guidance on how to work around it in the meantime. I feel like this is especially important due to the potential blast radius due to the nature of proxies
  - example: `services.traefik.supplementaryGroups` is made available to keep configuration concise, since this is a common setting users may want to change. Extra documentation is also provided directly in the module (and in assertions/warnings) so it's easily discoverable. If for some reason that causes issues, users may simply modify `systemd.services."name".supplementaryGroups` directly instead
  - example: Similarly, if `services.traefik.{user, group}` is changed, the module does not create the `traefik` user and leaves it up to the user how they wish to provide one (which could even be out of band)
- Wherever reasonable, internal logic ("glue") should be exposed through `defaultText` or `readOnly` options
  - There is minimal benefit, if any, to hiding this in the source code
  - Exposing logic like this can help users understand how a module works and how different options interact with other parts of the system, which can be incredibly helpful when debugging configurations - especially for those who may not be comfortable with reading source code yet.
  - This is especially helpful in absence of written documentation, and requires minimal effort on the part of the maintainer
- Extra care should be taken to ensure that options which look similar (e.g. `routing.{file, files}`) are made distinctly separate
  - This is another aspect that might seem trivial or not really worth it, but it makes a difference to the UX. I can't tell you how much time I've spent fixing technical issues that were caused by simple things like british/english spelling, mistyped options and the like. Let's just save everyone the time and make it abundantly clear they do very different things.
    - Though this is mostly anecdotal, I don't think this is just a nitpick on my end either - I got the feeling in my previous dealings with traefik that people found the whole static/dynamic configuration thing confusing, so they changed it to install/routing configuration to make it more distinct. 
  - This could be an extra warning in the option description, a different name such as `extraFiles`, or something of the like


That's all I have for now, I'll try to find time to do a more thorough review of the actual code if/when these are addressed. I can also try to write some unit tests (or at least some pseudo code) but I'm not sure when I'd have time. If someone else wants to do that feel free.

~Gramdalf
