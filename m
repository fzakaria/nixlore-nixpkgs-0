From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gst_all_1.gst-plugins-rs
Date: Sat, 18 Oct 2025 18:43:36 +0000
Message-ID: <453172.c3418734289@nixpkgs.nixlore.dev>
In-Reply-To: <453172@nixpkgs.nixlore.dev>
References: <453172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453172#issuecomment-3418734289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not see a reason at a glance.

On Sat, 18 Oct 2025, 11:33 Arnout Engelen, ***@***.***> wrote:

> *raboof* created an issue (NixOS/nixpkgs#453172)
> <https://github.com/NixOS/nixpkgs/issues/453172>
> Nixpkgs Revision
>
> cf3f5c4
> <https://github.com/NixOS/nixpkgs/commit/cf3f5c4def3c7b5f1fc012b3d839575dbe552d43>
> Introduction
>
> Building *gst_all_1.gst-plugins-rs* multiple times does not yield
> bit-by-bit identical
> results, complicating the detection of Continuous Integration (CI)
> breaches. For
> more information on this issue, visit reproducible-builds.org.
>
> Fixing bit-by-bit reproducibility also has additional advantages, such as
> avoiding hard-to-reproduce bugs, making content-addressed storage more
> effective
> and reducing rebuilds in such systems.
> Steps to reproduce 1. Build the package
>
> This step will build the package. Specific arguments are passed to the
> command
> to keep the build artifacts so we can compare them in case of differences.
>
> Execute the following command:
>
> nix-build '<nixpkgs>' -A gst_all_1.gst-plugins-rs && nix-build '<nixpkgs>' -A gst_all_1.gst-plugins-rs --check --keep-failed
>
> Or using the new command line style:
>
> nix build nixpkgs#gst_all_1.gst-plugins-rs && nix build nixpkgs#gst_all_1.gst-plugins-rs --rebuild --keep-failed
>
> 2. Compare the build artifacts
>
> If the previous command completes successfully, no differences were found
> and
> there's nothing to do, builds are reproducible.
> If it terminates with the error message error: derivation '<X>' may not
> be deterministic: output '<Y>' differs from '<Z>', use diffoscope to
> investigate
> the discrepancies between the two build outputs. You may need to add the
> --exclude-directory-metadata recursive option to ignore files and
> directories
> metadata (*e.g. timestamp*) differences.
>
> nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
>
> 3. Examine the build log
>
> To examine the build log, use:
>
> nix-store --read-log $(nix-instantiate '<nixpkgs>' -A PACKAGENAME)
>
> Or with the new command line style:
>
> nix log $(nix path-info --derivation nixpkgs#PACKAGENAME)
>
> Diffoscope log
>
> https://reproducible.nixos.org/diffoscope/gst-plugins-rs-cf3f5c4def3c/
>
> Notify maintainers
>
> This package does not list any maintainers. It is used in Gnome, so
> perhaps @NixOS/gnome <https://github.com/orgs/NixOS/teams/gnome> could
> have a look?
> ------------------------------
>
> *Note for maintainers:* Please tag this issue in your pull request
> description. (i.e. Resolves #ISSUE.)
> I assert that this issue is relevant for Nixpkgs
>
>    - I assert that this is not a duplicate of any known issue
>    <https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22>
>    .
>    - I assert that I have read the NixOS Code of Conduct
>    <https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md> and
>    agree to abide by it.
>
> Is this issue important to you?
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to issues you find important
> <https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc>
> .
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/453172>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY7UUGLJ7YNPXI4LCJT3YICQFAVCNFSM6AAAAACJRPEAMGVHI2DSMVQWIX3LMV43ASLTON2WKOZTGUZDQNBUHE3TKNQ>
> .
> You are receiving this because you are on a team that was mentioned.Message
> ID: ***@***.***>
>
