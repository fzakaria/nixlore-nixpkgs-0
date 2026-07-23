From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts: Missing static formats
Date: Thu, 23 Jul 2026 21:43:22 +0000
Message-ID: <542796.c5063832732@nixpkgs.nixlore.dev>
In-Reply-To: <542796@nixpkgs.nixlore.dev>
References: <542796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542796#issuecomment-5063832732
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not all software supports variable tech. I shouldn't have to learn about font tech to know what packages to pick.

Yes, that is a bug with that software, variable fonts have been announced and supported in browsers since 2016. It is similar to how some old software only supports bitmap fonts and not even normal TTF.
> From my understanding ttfautohint uses the same algorithm, but ttfautohint has facilities to handhold the system, the tool doesn't exist purely for Windows, but to improve artistic control of the hinting systems. Things you cannot do with fontconfig files.

I was speaking from looking at Google's build process, they do not use any fancy features of ttfautohint, it is purely the default configuration.
> stuff like video games use SDL, which does not use fontconfig.

It is kind of a toss-up, some games use fontconfig and some games hard-code the fonts (and don't use Noto). But the key thing here is SDL does not preclude use of freetype, in fact SDL_ttf is mostly a wrapper over fontconfig, freetype, and harfbuzz. From a packaging perspective the vendored fonts are a little annoying but typically it is ignored, as video games are somewhat of a special case with regards to versioning and maintenance patterns.
> I don't want to take over maintenance of the package. [...] Personally I think if the package maintainer wants to chase "Small packages" by only picking the most newist font tech, they should make it squarely an opt-in option, and provide proper standard interface for this sort of thing with nixpkgs. Dismissing my report without considering such issues is annoying and frustrating. The package is not working correctly, as any normal person would I expected it to.

So you have opinions about how the package should be maintained but you don't want to put in the work. What are you expecting exactly? That this maintainership decision which has been stable for 2 years will be changed?
> It was no easy to find, the fact this was caused by a packaging decision 2 years ago. No consideration for compatibility was made.

The consideration was made, was that the issues would be fixed when they came up. It has been two years and so far the issues have been small and manageable, typically as simple as upgrading the package in question.
> I wasted many hours wondering why my fonts looked like crap in Cantata

It looks like Cantata uses Qt6, which supports variable fonts. So it is not even clear that the variable fonts are the issue, or if switching the fonts is solving the problem for some other reason.
