From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Tue, 16 Jun 2026 16:46:28 +0000
Message-ID: <517382.rc3422505872@nixpkgs.nixlore.dev>
In-Reply-To: <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3422505872
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -131,6 +142,34 @@ sub runConfig {
> [...]
> +    my ($path) = @_;
> +    return unless -f $path;
> +    open my $in, "<", $path or die "Could not read $path: $!";
> +    my @lines = <$in>;
> +    close $in;
> +    my %seen;
> +    for my $line (@lines) {
> +        if ($line =~ /^(?:# )?CONFIG_([A-Za-z0-9_]+)\b/ && exists $emptyStringAnswers{$1}) {

Would it not make more sense to just match up to the first =, to be more robust about what characters might be included in a kernel config name?


```suggestion
        if ($line =~ /^(?:# )?CONFIG_([^=]+)=/ && exists $emptyStringAnswers{$1}) {
```
